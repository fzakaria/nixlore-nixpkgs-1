From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot upgrade to `23.11`
Date: Sun, 10 Dec 2023 10:36:21 +0000
Message-ID: <273311.c1848924528@nixpkgs.nixlore.dev>
In-Reply-To: <273311@nixpkgs.nixlore.dev>
References: <273311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273311#issuecomment-1848924528
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like you are using tuxedo-control-center, which is not part of Nixpkgs, and depends on Node.js 14, which is no longer available. You will need to update tuxedo-control-center to use a newer nodejs version.
