From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lttng-ust: 2.13.8 -> 2.13.9, modernize
Date: Tue, 03 Jun 2025 14:11:50 +0000
Message-ID: <413294.c2935466652@nixpkgs.nixlore.dev>
In-Reply-To: <413294@nixpkgs.nixlore.dev>
References: <413294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413294#issuecomment-2935466652
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work! I just ran all the docs and devdoc through diffoscope, they are (almost) bit-identical, with the only two difference:
- date appears as 1980
- system no longer appears as debian

This is entirely fine, and indeed the doc building does work! Well done :)
