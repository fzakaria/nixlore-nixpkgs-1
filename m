From: "jodogne" <jodogne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orthanc: init at 1.12.6, nixos/orthanc: init
Date: Thu, 13 Mar 2025 11:55:48 +0000
Message-ID: <385329.c2721004916@nixpkgs.nixlore.dev>
In-Reply-To: <385329@nixpkgs.nixlore.dev>
References: <385329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385329#issuecomment-2721004916
X-GitHub-Login: jodogne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have any other clue?

Maybe give a try with `"-DDCMTK_LIBRARIES=ofstd;oflog"`?
