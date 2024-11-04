From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal: 8 -> 9
Date: Mon, 04 Nov 2024 20:02:24 +0000
Message-ID: <352922.c2455594076@nixpkgs.nixlore.dev>
In-Reply-To: <352922@nixpkgs.nixlore.dev>
References: <352922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352922#issuecomment-2455594076
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries, I probably should've left a review instead, my bad.
I just pulled the latest master & built it, images aren't showing for me, and there are plenty of logs like:
```
2024-11-04T19:56:59.526924Z  WARN fractal::utils::media::image::queue: Could not load image from file: No image loaders are configured. You might need to install a package like glycin-loaders.
Used config: Config {
    image_loader: {},
    image_editor: {},
}
```
We should probably revert, as it breaks all images, including profile pictures and attachments.
