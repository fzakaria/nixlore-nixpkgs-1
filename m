From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive: upgrade gives "cannot find your MLT profile"
Date: Wed, 16 Apr 2025 12:53:20 +0000
Message-ID: <399197.c2809499876@nixpkgs.nixlore.dev>
In-Reply-To: <399197@nixpkgs.nixlore.dev>
References: <399197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399197#issuecomment-2809499876
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's kind of a known problem, yes. We need a more invasive patch to make it not even save that path in the config file.
