From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jelu: init at 0.90.5
Date: Fri, 27 Mar 2026 11:42:43 +0000
Message-ID: <473285.c4142013382@nixpkgs.nixlore.dev>
In-Reply-To: <473285@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285#issuecomment-4142013382
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260327114243.ITciOm6oXtNK6YQHd8qFRmKoelECk6JG1_4BgzvW_BQ@z>

Detected some missing Java modules that were not identified by `jdeps` but required for the application itself. Mainly the `jdk.crypto.ec` library -- for being able to agree in an SSL handshake -- necessary for fetching metadata.
