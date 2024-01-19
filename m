From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: x-pack (unfree enhanced component) missing in `pkgs.logstash`.
Date: Fri, 19 Jan 2024 12:40:32 +0000
Message-ID: <282048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282048
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, we have `pkgs.logstash` for unfree, `pkgs.logstash7-oss` for open sourced.  
I noticed unfree part (x-pack folder in tarball) not copy to output.  
https://github.com/NixOS/nixpkgs/blob/ac9ae3e1f8c1504b2a55ad6b67b4794d56ebc978/pkgs/tools/misc/logstash/7.x.nix#L54

@offlinehacker @basvandijk

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282048
