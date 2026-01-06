From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [enhancement] New category for sourceProvenance: machineGenerated
Date: Tue, 06 Jan 2026 22:14:18 +0000
Message-ID: <335487.c3716559159@nixpkgs.nixlore.dev>
In-Reply-To: <335487@nixpkgs.nixlore.dev>
References: <335487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335487#issuecomment-3716559159
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been thinking about source provenance for `buildNpmPackage`, and happend upon this issue. Since npm hosts transpiled/minified packages, all packages built using `buildNpmPackage` should be tagged as `sourceProvenance = [ lib.sourceTypes.binaryBytecode ];`, right? Based on a quick random sample, virtually no packages built using `buildNpmPackage` do that.
