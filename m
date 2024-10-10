From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: heimdal
Date: Thu, 10 Oct 2024 15:28:33 +0000
Message-ID: <347616.c2405439152@nixpkgs.nixlore.dev>
In-Reply-To: <347616@nixpkgs.nixlore.dev>
References: <347616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347616#issuecomment-2405439152
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going back to our derivation, I saw we have a patch for replacing bdb with mdb, didn't know if we had to account for that or do something similar for the failing build in the `source/lib/hdb`.
