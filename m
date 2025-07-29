From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Tue, 29 Jul 2025 07:34:21 +0000
Message-ID: <406725.c3131082450@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-3131082450
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~whenever staging-next is merged to master and the channel advances~~
Edit: This PR first needs to be ready. It was waiting on the `libxml2_13`, which has now reached `master`: https://github.com/NixOS/nixpkgs/pull/425387

This means @different-error can now use that libxml version:

> I intend to use the libxml2_13 package once that completes
