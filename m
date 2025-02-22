From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alcom: 1.8.2 -> 1.0.1
Date: Sat, 22 Feb 2025 15:42:48 +0000
Message-ID: <368786.c2676268692@nixpkgs.nixlore.dev>
In-Reply-To: <368786@nixpkgs.nixlore.dev>
References: <368786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368786#issuecomment-2676268692
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds so far, but the issue i hope it would fix is still present. Not sure if thats just a me thing or a common thing, but ALCOM doesnt seem to detect unityhub on its own, and when i press the "Select" button to give it the path by hand, i get this error in the terminal followed by ALCOM crashing. 
Is this a packaging issue or a software issue? Im on Plasma 6 in case that matters here.

> (ALCOM:56524): GLib-GIO-ERROR **: 16:39:37.867: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Trace/breakpoint trap (core dumped)
