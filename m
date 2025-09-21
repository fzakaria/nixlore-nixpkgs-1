From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-cd-graphical-calamares-cosmic: init
Date: Sun, 21 Sep 2025 08:35:44 +0000
Message-ID: <402741.c3315754685@nixpkgs.nixlore.dev>
In-Reply-To: <402741@nixpkgs.nixlore.dev>
References: <402741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402741#issuecomment-3315754685
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would also suggest talking to the Infra team. There were serious efforts to reduce the size of the ISOs and unify them because they take up a considerable amount of our cache. They (and @ElvishJerricco was involved when I remember correctly) are maybe able to answer your question.

@leona-ya would it be possible to build the ISO _once per release_? Kind of like a "golden" image. The primary reason to not include the COSMIC DE in the combined graphical ISO is to prevent choice paralysis in the bootloader menu. And we (me and some folks I talked to at NixCon '25) want a COSMIC ISO so that the users thinking of switching to or trying the COSMIC DE can give it a go in a live environment, without needing to commit to it.
