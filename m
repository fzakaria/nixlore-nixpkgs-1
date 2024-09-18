From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ondsel: init at 2024.2.2
Date: Wed, 18 Sep 2024 07:54:11 +0000
Message-ID: <341993.c2357759080@nixpkgs.nixlore.dev>
In-Reply-To: <341993@nixpkgs.nixlore.dev>
References: <341993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341993#issuecomment-2357759080
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the stable release of FreeCAD 1.0 imminent, I'm wondering if it's even worthwhile to package Ondsel ES separately, given that all they really do is package some addons on top of vanilla FreeCAD, as they are very involved in upstreaming their own changes back to FreeCAD. :thinking: 

If you just install these addons via the built-in addon manager, you'll have effectively the same experience.
