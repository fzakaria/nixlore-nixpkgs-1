From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphical installer ISOs are not accessible
Date: Mon, 02 Sep 2024 17:55:40 +0000
Message-ID: <339070.c2325154768@nixpkgs.nixlore.dev>
In-Reply-To: <339070@nixpkgs.nixlore.dev>
References: <339070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339070#issuecomment-2325154768
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently `Meta`+`Alt`+`S` is the shortcut to start the screen reader on both GNOME and Plasma. It works for me on the GNOME ISO, but takes an unusual‐seeming amount of time to start in my VM (~10 seconds?). It still does not read out the installer window, which suggests to me that we may be missing some Qt accessibility glue in the GNOME installer ISO.
