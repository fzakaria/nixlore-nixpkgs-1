From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: does not work with datacenter driver
Date: Tue, 08 Apr 2025 13:15:05 +0000
Message-ID: <397065.c2786404072@nixpkgs.nixlore.dev>
In-Reply-To: <397065@nixpkgs.nixlore.dev>
References: <397065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397065#issuecomment-2786404072
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the report @yellowhat!

Can you confirm whether you have a valid JSON file at `/var/run/cdi/nvidia-container-toolkit.json`, and also what gets printed when running `jq '.devices[].name' /var/run/cdi/nvidia-container-toolkit.json`
