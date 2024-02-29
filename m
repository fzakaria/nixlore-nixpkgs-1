From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slade: 3.2.4 -> 3.2.5; fix GIO related crashes; fix wayland
Date: Thu, 29 Feb 2024 05:21:20 +0000
Message-ID: <276565.c1970423649@nixpkgs.nixlore.dev>
In-Reply-To: <276565@nixpkgs.nixlore.dev>
References: <276565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276565#issuecomment-1970423649
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package depends on `freeimage` which is now marked as insecure.

I'm unsure about what should be done in this situation.
Should I put any warning or something?
