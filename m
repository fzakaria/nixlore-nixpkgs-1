From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prusa Slicer won't open, segmentation fault errors
Date: Fri, 16 Aug 2024 08:50:55 +0000
Message-ID: <328235.c2293105828@nixpkgs.nixlore.dev>
In-Reply-To: <328235@nixpkgs.nixlore.dev>
References: <328235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328235#issuecomment-2293105828
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my experience setting variables like __GLX_VENDOR_LIBRARY_NAME globally usually causes issues with some applications. I would recommend to only set them for specific applications.
