From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] net-tools: adjust homepage to have index-able URL
Date: Mon, 14 Apr 2025 20:08:17 +0000
Message-ID: <396587.c2802867454@nixpkgs.nixlore.dev>
In-Reply-To: <396587@nixpkgs.nixlore.dev>
References: <396587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396587#issuecomment-2802867454
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst src url is the way to go for e.g. github based repositories. However classical unix tools like elfutils or coreutils are to be matched based on a common identifier.

No one understands nix specific "mirror://" url's and you can download the same package from different locations / ftp / mirrors as well. Therefore the identifier everyone understands is "where the tool originates from", aka. homepage.

IMHO this issue should get reopened again, it is a simple change overall and the mentioned homepage is a simple redirect to the official url anyhow. Please checkout on your own: https://openhub.net/p/306860

In addition others can benefit from this simple change, while using SBOM tools like Blackduck and bringing together the strenght of nix with corporate requirements. It is up to you to decide SBOM requirements vs "this url does not look nice"
