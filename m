From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open WebUI: Web Search use Google PSE causes core dump
Date: Sun, 14 Jul 2024 07:00:21 +0000
Message-ID: <325673.c2227218874@nixpkgs.nixlore.dev>
In-Reply-To: <325673@nixpkgs.nixlore.dev>
References: <325673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325673#issuecomment-2227218874
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Great (I see you applied both changes, so it is a bit unclear if this is from setting coretype for OpenBLAS, or from some improvement in Open-Webui 0.3.8 ? On the other hand, the upstream report was against OpenBLAS built and run on a Haswell host)

I will do more tests in the upcoming days but as far as I can tell, I'm unable to reproduce the issue with Open-WebUI 0.3.8, with or without setting the OpenBLAS coretype.
