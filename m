From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ibus-table-chinese: 1.8.3 -> 1.8.12
Date: Thu, 12 Jun 2025 22:14:02 +0000
Message-ID: <414595.c2968300750@nixpkgs.nixlore.dev>
In-Reply-To: <414595@nixpkgs.nixlore.dev>
References: <414595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414595#issuecomment-2968300750
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ibus-table> -:1: parser error : Start tag expected, '<' not found
ibus-table> /nix/store/g4p06k079d85qk8j66i66za3m5vl7wd2-docbook2X-0.8.8/bin/.sgml2xml-isoent
ibus-table> ^
ibus-table> unable to parse -
ibus-table> Unable to recognise encoding of this document at /nix/store/4mj20w2bmx7f86xwfafv20iha725zh1n-perl5.40.0-XML-SAX-1.02/lib/perl5/site_perl/5.40.0/XML/SAX/PurePerl/EncodingDetect.pm line 100.
ibus-table> Document requires an element [Ln: 1, Col: 0]
ibus-table>  /nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin/mkdir -p '/nix/store/8fdy5lcmvlyp1nc3z7v8449rkl4kz9x4-ibus-table-1.17.12/share/man/man1'
ibus-table>  /nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin/install -c -m 644 ./ibus-table-createdb.1 '/nix/store/8fdy5lcmvlyp1nc3z7v8449rkl4kz9x4-ibus-table-1.17.12/share/man/man1'
ibus-table> install: cannot stat './ibus-table-createdb.1': No such file or directory
```
