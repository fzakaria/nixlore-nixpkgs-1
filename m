From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst_all_1.gst-plugins-good is missing soup, needed for radiotray-ng
Date: Sat, 23 Dec 2023 01:30:55 +0000
Message-ID: <271960.c1868164656@nixpkgs.nixlore.dev>
In-Reply-To: <271960@nixpkgs.nixlore.dev>
References: <271960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271960#issuecomment-1868164656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue title is misleading. The loading of the library is broken but gst-plugins-good is actually compiled against libsoup.
