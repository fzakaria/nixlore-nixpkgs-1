From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ida-free: https://web.archive.org/ is unreachable
Date: Fri, 11 Oct 2024 13:01:08 +0000
Message-ID: <347919.c2407368310@nixpkgs.nixlore.dev>
In-Reply-To: <347919@nixpkgs.nixlore.dev>
References: <347919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347919#issuecomment-2407368310
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://www.theverge.com/2024/10/9/24266419/internet-archive-ddos-attack-pop-up-message

I think this should be resolved soon without any changes. If you want to work around it now, just remove the archive mirror so that it's downloaded only from the Hex-Rays website. What other fix did you have in mind when you say "this would be easily fixable but i can't find any resource without registering myself on the website"?
