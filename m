From: "zyhe16" <zyhe16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Flatpak: NixOS-integrated Flatpak package management
Date: Thu, 10 Oct 2024 07:50:58 +0000
Message-ID: <347605.c2404338968@nixpkgs.nixlore.dev>
In-Reply-To: <347605@nixpkgs.nixlore.dev>
References: <347605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347605#issuecomment-2404338968
X-GitHub-Login: zyhe16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I really wouldn't call this declarative because package versions automatically update, and are tied to flatpak's servers, not nixpkgs.
> 
> I can understand the idea here, but I'm honestly not super for it because it sounds like a very quick maintainer burden. Imagine a random package update suddenly stops working, the first place people will come to is here, not upstream.

You're right and I absolutely got your point.

"Declarative" isn't indeed the most accurate term here, I didn't think of that. "NixOS-integrated Flatpak management" might be more appropriate.

Regarding the maintainer burden, we could:
1. Add clear documentation directing users to Flatpak upstream for package-specific issues.
2. Include a warning in the configuration about Flatpak's independent updates.

Also, to address this concern, I can probably add an option to prevent Flatpak's automatic updates, giving users more control and potentially reducing unexpected issues.

My main idea is to improve Flatpak integration with user being able to manage Flatpak packages more conveniently as well as not shifting responsibility to NixOS maintainers. I'm open to suggestions on how to refine this approach to better align with NixOS principles!
