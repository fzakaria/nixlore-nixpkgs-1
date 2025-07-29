From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp: disable LTO
Date: Tue, 29 Jul 2025 08:54:48 +0000
Message-ID: <422814.c3131371169@nixpkgs.nixlore.dev>
In-Reply-To: <422814@nixpkgs.nixlore.dev>
References: <422814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422814#issuecomment-3131371169
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please try out 11.29.0 which is available on master (https://github.com/NixOS/nixpkgs/pull/429058) & release-25.05 (#429123). This includes an update to the Firefox base, and as vanilla Firefox is also affected by this according to above reports, might fix it.
