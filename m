From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.openssh: Added SFTP testcase
Date: Thu, 15 May 2025 13:28:53 +0000
Message-ID: <389118.r2843703437@nixpkgs.nixlore.dev>
In-Reply-To: <389118@nixpkgs.nixlore.dev>
References: <389118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389118#pullrequestreview-2843703437
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I like the idea of a test covering sftp behaviour. I see [`services.openssh.allowSFTP`](https://search.nixos.org/options?channel=unstable&show=services.openssh.allowSFTP&from=0&size=50&sort=relevance&type=packages&query=allowsftp) is enabled by default, so maybe for the sake of test maintainability/simplicity, the test setup could rely on that, rather than on defining things like `services.openssh.settings.Subsystem` directly in the test?
