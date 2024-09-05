From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine module does not autostart
Date: Thu, 05 Sep 2024 21:21:49 +0000
Message-ID: <339865.c2332650203@nixpkgs.nixlore.dev>
In-Reply-To: <339865@nixpkgs.nixlore.dev>
References: <339865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339865#issuecomment-2332650203
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can confirm it does start automatically after I restart my DM. Is this default NixOS behavior? not to start a service or at least warn that it may need to be started automatically? (I believe HM adds some warnings when units need to be started which is nice.)

It should automatically restart if a config option change requires a restart. Because if you don't you end of up "ghost" like settings that aren't in your config
