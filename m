From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add "/run/opengl-driver" to jellyfin runtimeDeps
Date: Sun, 09 Jun 2024 11:34:23 +0000
Message-ID: <315415.c2156455511@nixpkgs.nixlore.dev>
In-Reply-To: <315415@nixpkgs.nixlore.dev>
References: <315415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315415#issuecomment-2156455511
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The intel-media-sdk mentions security issues that makes me think it would be preferable to set ffmpeg to use oneVPL via a flag?

@PJungkamp @Atemu There are a number of CVE's for intel media sdk https://cve.mitre.org/cgi-bin/cvekey.cgi?keyword=Intel+Media+SDK. Intel recommends upgrading to oneVPL https://www.intel.com/content/www/us/en/security-center/advisory/intel-sa-00935.html. It looks like oneVPL supports legacy hardware https://www.intel.com/content/www/us/en/docs/onevpl/upgrade-from-msdk/2023-1/onevpl-hardware-support-details.html.
