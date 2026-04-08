From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: soju NixOS module should support ACME
Date: Wed, 08 Apr 2026 14:25:01 +0000
Message-ID: <353554.c4206984899@nixpkgs.nixlore.dev>
In-Reply-To: <353554@nixpkgs.nixlore.dev>
References: <353554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353554#issuecomment-4206984899
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

speaking from experience: systemd does not update the credentials until you restart the service. Some support for updating credentials on reload instead of restart have been added in systemd 260 iirc, but not enabled by default. The acme module has options for restarting a specified systemd service after updating the certificate.
