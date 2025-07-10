From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: verapdf
Date: Thu, 10 Jul 2025 10:18:18 +0000
Message-ID: <423208.c3056764895@nixpkgs.nixlore.dev>
In-Reply-To: <423208@nixpkgs.nixlore.dev>
References: <423208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423208#issuecomment-3056764895
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version on master currently builds fine (it has a newer version and a currently working hash). The changing hash of the Maven dependencies is a known issue. The hash is stable for some time (rebuilding the Maven dependencies multiple times in a row does lead to a consistent hash). But after some time (usually weeks) the hash does change. I'm not sure why, but it would be worthwhile to fix.
