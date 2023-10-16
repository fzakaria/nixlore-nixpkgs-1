From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: delete unused paths in source tarball
Date: Mon, 16 Oct 2023 10:13:16 +0000
Message-ID: <261285.c1764153781@nixpkgs.nixlore.dev>
In-Reply-To: <261285@nixpkgs.nixlore.dev>
References: <261285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261285#issuecomment-1764153781
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Long-term we could also consider re-using the gclient code from electron update script to get more control over what we fetch, and share submodules across electron and several chromium versions
