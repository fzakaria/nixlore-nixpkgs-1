From: "micartey" <micartey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCad: Segmentation fault
Date: Thu, 12 Jun 2025 10:34:10 +0000
Message-ID: <392387.c2966078977@nixpkgs.nixlore.dev>
In-Reply-To: <392387@nixpkgs.nixlore.dev>
References: <392387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392387#issuecomment-2966078977
X-GitHub-Login: micartey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I normally agree, but this is graphics stuff. It is not due to some wrong handling inside the application...

This might be related:
- https://gitlab.com/kicad/code/kicad/-/issues/?sort=created_date&state=closed&search=glx&first_page_size=20&show=eyJpaWQiOiIyMDc5OCIsImZ1bGxfcGF0aCI6ImtpY2FkL2NvZGUva2ljYWQiLCJpZCI6MTY2NTY0MDkzfQ%3D%3D

And whatever issues I found, kicad basically says "report that to NVIDIA".
