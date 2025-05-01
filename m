From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fitparse: init at 1.2.0; garmin-grafana: init at 0.3.0
Date: Thu, 01 May 2025 09:18:00 +0000
Message-ID: <403107.c2844444931@nixpkgs.nixlore.dev>
In-Reply-To: <403107@nixpkgs.nixlore.dev>
References: <403107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403107#issuecomment-2844444931
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! I also just added the dashboard's JSON file to the derivatin's `passthru` attribute, this way it can be directly referenced when using `services.grafana.provision.dashboards.settings.providers.*.options.path`.

I'm marking it as ready now.
