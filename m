From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sis: init at 1.0.1
Date: Fri, 11 Dec 2026 08:31:32 +0000
Message-ID: <600240.r6295452054@nixpkgs.nixlore.dev>
In-Reply-To: <600240@nixpkgs.nixlore.dev>
References: <600240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600240#pullrequestreview-6295452054
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211083132.8KCSYCLCDmvsRsAzWS7UVwZD-gQ2fIiGHzHKYkwlVjU@z>

This package has a dependency on systemd. However, in its current form, it will build in a systemd-free environment—only to end up being non-functional. That is not acceptable.
