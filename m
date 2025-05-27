From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typescript: 5.8.2 -> 5.8.3
Date: Tue, 27 May 2025 13:57:54 +0000
Message-ID: <411350.c2912620761@nixpkgs.nixlore.dev>
In-Reply-To: <411350@nixpkgs.nixlore.dev>
References: <411350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411350#issuecomment-2912620761
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we also adjust `ags_1` for this tsc?

Thanks for the ping, it's nice seeing maintainers notify maintainers of dependant packages on build failure. 

A patch is welcome. The reason we kept it because `ags` (v2) is entirely backwards incompatible with `ags_1` widgets and configs. 

If there's no way to fix the errors, we could just remove it as a last resort.
