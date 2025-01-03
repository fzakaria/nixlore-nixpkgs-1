From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebeat8: init at 8.16.1
Date: Fri, 03 Jan 2025 07:46:11 +0000
Message-ID: <364263.rc1901538173@nixpkgs.nixlore.dev>
In-Reply-To: <364263.patch.dc72483b0aa3@nixpkgs.nixlore.dev>
References: <364263@nixpkgs.nixlore.dev> <364263.patch.dc72483b0aa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364263#discussion_r1901538173
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filebeat8/package.nix b/pkgs/by-name/fi/filebeat8/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  subPackages = [ "filebeat" ];
> +  vendorHash = "sha256-wspQImG/cxWglwojweuH+h5abTSrtcK6F8cpBeCDH/U=";
> +
> +  meta = with lib; {
> +    description = "Tails and ships log files";
> +    homepage = "https://github.com/elastic/beats";
> +    license = licenses.asl20;

```suggestion
    homepage = "https://github.com/elastic/beats";
    changelog = "https://www.elastic.co/guide/en/beats/libbeat/${version}/release-notes-${version}.html";
    license = licenses.asl20;
```
