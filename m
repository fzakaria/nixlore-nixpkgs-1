From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Sat, 12 Jul 2025 20:22:20 +0000
Message-ID: <406725.c3066020360@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-3066020360
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- set version to 4.0.0
- tested using openvpn and nordlynx technologies
- removed CVE-2025-6021 since afaik it does not apply to libxml2 v2.13.8 (and no other CVEs apply to the same version)
- stored openvpn patches locally to avoid depending on third party url which may change in the future
- I opened an [issue upstream](https://github.com/NordSecurity/nordvpn-linux/issues/967) to clarify questions regarding configuration encryption

Thanks for the reviews everyone!
