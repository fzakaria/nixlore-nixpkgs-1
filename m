From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rocmPackages_[56].miopen` tests fail to build, `rocmPackages_6.miopen` is broken
Date: Sat, 11 Apr 2026 19:53:22 +0000
Message-ID: <299156.c4230080305@nixpkgs.nixlore.dev>
In-Reply-To: <299156@nixpkgs.nixlore.dev>
References: <299156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299156#issuecomment-4230080305
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MIOpen is now in a better state, missed this issue. First addressed by #367695, and subsequent work such as #507733 introduced impureTests to verify key kernels work via MIOpen driver.
