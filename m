From: "kennystrawnmusic" <kennystrawnmusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cutter
Date: Sat, 09 Mar 2024 06:24:20 +0000
Message-ID: <293783.c1986748590@nixpkgs.nixlore.dev>
In-Reply-To: <293783@nixpkgs.nixlore.dev>
References: <293783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293783#issuecomment-1986748590
X-GitHub-Login: kennystrawnmusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Captured far more relevant compiler output in the description of #294438, and it seems related to the use of deprecated capitalized Boolean literals by the old versions of Rizin and Cutter currently in the tree. Yes, definitely related to the tracking issue mentioned previously by @emilytrau.
