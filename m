From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-component-tests: Remove top level attribute
Date: Sat, 11 Jan 2025 10:36:55 +0000
Message-ID: <364068.c2585198295@nixpkgs.nixlore.dev>
In-Reply-To: <364068@nixpkgs.nixlore.dev>
References: <364068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364068#issuecomment-2585198295
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt so just having `passthru.tests` being build in nixpkgs-review would be enough for your usecase? Would it be fine if this just happens if home-assistant was explicitly selected?
