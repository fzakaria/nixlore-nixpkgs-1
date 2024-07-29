From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: black/glitchy screen upon boot since https://github.com/NixOS/nixpkgs/pull/279789 with amd+nvidia GPUs in laptop
Date: Mon, 29 Jul 2024 17:44:23 +0000
Message-ID: <330379.c2256550303@nixpkgs.nixlore.dev>
In-Reply-To: <330379@nixpkgs.nixlore.dev>
References: <330379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330379#issuecomment-2256550303
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some rather painful bisection later it appears my issue is not related to this after all, and is instead caused by a GNOME extension update from https://github.com/NixOS/nixpkgs/pull/325257. I'll direct my investigations there, apologies for the noise 🙇‍♂️
