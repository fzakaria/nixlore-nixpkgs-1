From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CVE-2024-28182: nghttp2 HTTP/2 CONTINUATION frame DOS vulnerability
Date: Fri, 05 Apr 2024 17:19:25 +0000
Message-ID: <301889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301889
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[CVE-2024-28182](https://nvd.nist.gov/vuln/detail/CVE-2024-28182) documents the [HTTP/2 CONTINUATION frame vulnerability](https://nowotarski.info/http2-continuation-flood/) in `nghttp2`.

This is mitigated by upgrading to `nghttp2-1.61.0` which the following PR does: #301545.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301889
