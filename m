From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: standardnotes 3.181.23 is just a blank window with almost all of the UI missing
Date: Tue, 02 Jan 2024 07:06:59 +0000
Message-ID: <278191.c1873677237@nixpkgs.nixlore.dev>
In-Reply-To: <278191@nixpkgs.nixlore.dev>
References: <278191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278191#issuecomment-1873677237
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw something similar and found it was related to the secrets service. I went to the KDE wallet manager, hit "Open wallet", and the problem went away after restarting the app.

We should at least have a standardnotes-bin package that uses upstream's binaries.
