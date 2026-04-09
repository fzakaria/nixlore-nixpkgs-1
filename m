From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadow: depend xauth on if a graphical desktop is enabled
Date: Thu, 09 Apr 2026 06:06:16 +0000
Message-ID: <380154.r4080008562@nixpkgs.nixlore.dev>
In-Reply-To: <380154@nixpkgs.nixlore.dev>
References: <380154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380154#pullrequestreview-4080008562
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Alternatively, should `security.pam.services.su.forwardXAuth = true` be set in the services.graphical-desktop.enable module, to avoid "layer inversion" issues that are being addressed in PRs like https://github.com/NixOS/nixpkgs/pull/507727 and https://github.com/NixOS/nixpkgs/pull/507873 ?
