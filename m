From: "esahin90" <esahin90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: add options for privileged services
Date: Mon, 01 Jun 2026 13:33:14 +0000
Message-ID: <411705.c4593067700@nixpkgs.nixlore.dev>
In-Reply-To: <411705@nixpkgs.nixlore.dev>
References: <411705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411705#issuecomment-4593067700
X-GitHub-Login: esahin90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Afterwards I learned, that technically you can also achieve the same behavior with the registrationFlags option inside this module, but this creates a cleaner integration
