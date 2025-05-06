From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ventoy*: Questionable upstream
Date: Tue, 06 May 2025 15:04:05 +0000
Message-ID: <404663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404663
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Synopsis

In the aftermath of the XZ incident, an [issue](https://github.com/ventoy/Ventoy/issues/2795) was raised upstream about the large amount of binary blobs, which so far got completely ignored. Long story short it comes down to pretty much 2 issues.

- Blobs could contain malware. While unlikely, the missing upstream acknowledgement (daresay ignorance) should raise the eyebrow of any sane person
- Any blobs of copyleft-licensed (GPL and similar) software are likely in violation of their license

# Suggested Actions

- `meta.license = lib.licenses.unfree` to at band-aid inherited licensing issues
- Removal
- Package https://github.com/fnr1r/ventoy-meta instead, a recent (2 month old at the time of writing), alpha-quality, blobless fork

---

Further discussion or ideas welcome

Maintainer ping: @JohnRTitor

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404663
