From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant secretsFile changes wrt special characters
Date: Wed, 16 Oct 2024 18:33:46 +0000
Message-ID: <342140.c2417611657@nixpkgs.nixlore.dev>
In-Reply-To: <342140@nixpkgs.nixlore.dev>
References: <342140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342140#issuecomment-2417611657
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i can't find anything on how wpa_supplicant's external secrets work. i got PSKs working but not having the password for a WPA-EAP network be an external secret. when i put in the password directly into the config file in double quotes it works but when i reference it as an external secret (quoted or not in secretsFile) it doesn't work
