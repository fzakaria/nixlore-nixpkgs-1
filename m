From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: Improve layer sharing for large images
Date: Sat, 06 Sep 2025 15:22:28 +0000
Message-ID: <355189.c3262405048@nixpkgs.nixlore.dev>
In-Reply-To: <355189@nixpkgs.nixlore.dev>
References: <355189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355189#issuecomment-3262405048
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron I think I've addressed everything except for `lib.extendMkDerivation`, I don't really understand how that works.
