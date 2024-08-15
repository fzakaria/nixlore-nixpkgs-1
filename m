From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpsl: make python both a build and runtime dependency
Date: Thu, 15 Aug 2024 17:07:32 +0000
Message-ID: <321150.c2291734330@nixpkgs.nixlore.dev>
In-Reply-To: <321150@nixpkgs.nixlore.dev>
References: <321150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321150#issuecomment-2291734330
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python can't (or at least refuses to) cross compile for NetBSD, so maybe the thing to do where we can't cross compile Python is just to not install the Python scripts?  (Or leave them with unpatched shebangs, in case there's system Python?)
