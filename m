From: "niklasthorild" <niklasthorild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong timezone in Proton
Date: Thu, 05 Mar 2026 14:18:49 +0000
Message-ID: <338266.c4005391097@nixpkgs.nixlore.dev>
In-Reply-To: <338266@nixpkgs.nixlore.dev>
References: <338266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338266#issuecomment-4005391097
X-GitHub-Login: niklasthorild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone stumbling in here with the same issue and the fix mentioned above didn't help; some games need the TZ variable to be set in a different format from the usual "Europe/Stockholm", and instead be set to "CET-1CEST" for example.
