From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr_3: 3.2.4 -> 3.3.3
Date: Fri, 13 Dec 2024 17:02:15 +0000
Message-ID: <352826.c2541873191@nixpkgs.nixlore.dev>
In-Reply-To: <352826@nixpkgs.nixlore.dev>
References: <352826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352826#issuecomment-2541873191
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There aren't any security fixes to openEXR from what we have packaged now to this update. If you all want to backport the jpegxl patch, that would be awesome, however I'm also OK to wait for a jpegxl release that contains the fix, given that it doesn't take them too long.
