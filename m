From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: accept version & perform runtime checks
Date: Tue, 23 Jul 2024 10:43:32 +0000
Message-ID: <324248.c2244874126@nixpkgs.nixlore.dev>
In-Reply-To: <324248@nixpkgs.nixlore.dev>
References: <324248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324248#issuecomment-2244874126
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like it would be a simple change to just allow all versions by default and external users can override with the versions they want to use. That would satisfy everyone, right? I agree that hardcoding an arbitrary list in Nixpkgs makes no sense.
