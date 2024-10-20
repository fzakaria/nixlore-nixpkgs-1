From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taterclient-ddnet: init at 8.6.0
Date: Sun, 20 Oct 2024 09:55:28 +0000
Message-ID: <346206.c2424796589@nixpkgs.nixlore.dev>
In-Reply-To: <346206@nixpkgs.nixlore.dev>
References: <346206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346206#issuecomment-2424796589
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that the .desktop file points at the wrong binary (`Exec=DDNet %u`) and also has a name that conflicts with DDNet (`share/applications/ddnet.desktop `)
