From: "jodogne" <jodogne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orthanc: init at 1.12.6, nixos/orthanc: init
Date: Thu, 13 Mar 2025 13:23:01 +0000
Message-ID: <385329.c2721246346@nixpkgs.nixlore.dev>
In-Reply-To: <385329@nixpkgs.nixlore.dev>
References: <385329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385329#issuecomment-2721246346
X-GitHub-Login: jodogne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is really hard for me to guess without an access to an instance of NixOS, unfortunately I don't have the time to learn how to use NixOS by myself. Looking at the source code of DCMTK, the symbol `OFDate::~OFDate()` should be defined in the `libofstd.so` shared library. You might try to swap the order of the shared libraries in the `DCMTK_LIBRARIES` argument by using `"-DDCMTK_LIBRARIES=oflog;ofstd"`.
