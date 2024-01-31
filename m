From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paper-plane: init at 0.1.0-beta.5
Date: Wed, 31 Jan 2024 04:10:45 +0000
Message-ID: <284804.c1918346939@nixpkgs.nixlore.dev>
In-Reply-To: <284804@nixpkgs.nixlore.dev>
References: <284804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284804#issuecomment-1918346939
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should fix it. Linux doesn't seem to select the same gtk4 library from two directories at the same time (one is the patched gtk4, the other is the original, probably introduced due to libadwaita), so no problem occurs.
