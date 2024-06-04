From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pywalfox-native: fixup manifest installation
Date: Tue, 04 Jun 2024 08:30:18 +0000
Message-ID: <282408.c2146924318@nixpkgs.nixlore.dev>
In-Reply-To: <282408@nixpkgs.nixlore.dev>
References: <282408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282408#issuecomment-2146924318
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa I looked into the `improved-installation` branch of pywalfox-native (https://github.com/Frewacom/pywalfox-native/tree/improved-installation), I didn't really like the idea of deviating from the pypi master, however this version fixes all the issues with the installation and removes the need for the patches that I did on the nix side. I skimmed through the commits of said branch and it looks like the changes are only related to better environment handling and installation. So I propose to use this version directly instead.
