From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.1.7 -> 0.1.9
Date: Tue, 08 Jul 2025 08:49:16 +0000
Message-ID: <421992.c3047955039@nixpkgs.nixlore.dev>
In-Reply-To: <421992@nixpkgs.nixlore.dev>
References: <421992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421992#issuecomment-3047955039
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream `package-lock.json` is missing the `resolved` and `integrity` fields for certain dependencies since version 0.1.7, leading to the build failure.
I have submitted a pull request upstream to address this issue (google-gemini/gemini-cli#3501).
In the interim, the attached patch should provide a workaround for the version 0.1.9.
[0001-build-deps-Add-missing-resolved-and-integrity-for-al.patch](https://github.com/user-attachments/files/21118249/0001-build-deps-Add-missing-resolved-and-integrity-for-al.patch)
