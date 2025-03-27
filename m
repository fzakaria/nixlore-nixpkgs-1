From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawterm: 0-unstable-2025-01-13 -> 0-unstable-2025-03-18
Date: Thu, 27 Mar 2025 15:20:24 +0000
Message-ID: <390927.r2722160670@nixpkgs.nixlore.dev>
In-Reply-To: <390927@nixpkgs.nixlore.dev>
References: <390927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390927#pullrequestreview-2722160670
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The wayland tests fail because cage has tightened their assumptions about the wayland protocol again, however the wayland client still does work in wlroots based compositors in my anecdotal tests. The X11 backend still seems to be working as expected. This update just keeps drawterm up to date with some devip changes in 9front. Considering the cage tests are likely broken with the current version of the package I don't think it makes much sense to delay this, considering the wayland shuffling will likely have to be further debugging and testing against other compositors.

Reviewed-by: majiru <majiru@users.noreply.github.com>
