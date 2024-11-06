From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s_1_31: 1.31.1+k3s1 -> 1.31.2+k3s1
Date: Wed, 06 Nov 2024 10:45:52 +0000
Message-ID: <352182.c2459412063@nixpkgs.nixlore.dev>
In-Reply-To: <352182@nixpkgs.nixlore.dev>
References: <352182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352182#issuecomment-2459412063
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, we should address the flaky multi-node test somehow...

Seems that the flaky test wasn't introduced by the update as it has happened before: https://github.com/NixOS/nixpkgs/pull/343296#issuecomment-2367813385
