From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-component-tests: Remove top level attribute
Date: Sat, 11 Jan 2025 10:42:39 +0000
Message-ID: <364068.c2585199643@nixpkgs.nixlore.dev>
In-Reply-To: <364068@nixpkgs.nixlore.dev>
References: <364068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364068#issuecomment-2585199643
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be fine if this just happens if home-assistant was explicitly selected?

No. We want to make sure the respective component test still passes when a Python library used by Home Assistant is updated. Adding the component tests to every library's passthru.tests would be a ton of work (there are hundreds of them and they keep changing).
