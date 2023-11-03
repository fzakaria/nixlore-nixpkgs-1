From: "LSleutsky" <LSleutsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i915 doesn't work in Linux 6.6.0
Date: Fri, 03 Nov 2023 15:36:38 +0000
Message-ID: <265187.c1792664256@nixpkgs.nixlore.dev>
In-Reply-To: <265187@nixpkgs.nixlore.dev>
References: <265187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265187#issuecomment-1792664256
X-GitHub-Login: LSleutsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm having a similar issue here, but in my case it _looks_ like it's hanging, but it's only the framebuffer, so after typing my drive encryption password, the ssytem boots and as soon as the display manager starts, everything acts normal

I can confirm that this same issue is happening with me. I see the `loading i915 module` console message, and then it appears like its hung, but if I enter my username and password (_in this case, a fingerprint authentication_) - without any visual feedback on screen - and then type `Hyprland`, my WM loads just fine, and is on kernel 6.6.0, without any other (_noticeable_) issues...
