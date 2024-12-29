From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (Flake) Build failure: edencommon (and therefore watchman) on arm64-darwin intermittently fails to build on master
Date: Sun, 29 Dec 2024 20:14:46 +0000
Message-ID: <368745.c2564828771@nixpkgs.nixlore.dev>
In-Reply-To: <368745@nixpkgs.nixlore.dev>
References: <368745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368745#issuecomment-2564828771
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eeep. Thanks for reporting. Yeah, like @emilazy has said, probably what we need to do is to skip that test. I'll likely have some time this evening to throw up a PR. Hopefully it won't cause too many rebuilds, although if it does I'll probably target staging-master (ty again Emily for your pointers in the last PR)
