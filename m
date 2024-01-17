From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Access to files (not directory) on zfs through samba stopped working after upgrade to 23.11
Date: Wed, 17 Jan 2024 07:50:54 +0000
Message-ID: <281481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281481
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Access to files (not directory) on zfs through samba stopped working after upgrade to 23.11. Access to directories still work and I can ls them but without adding `wide links` I cannot ls specific file. Even with `wide links` the 'not permitted' error is returned.

I can access file by direct path (which is also mounted).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create zfs volume
2. Make symlink in it
3. Export it via samba

### Expected behavior
I can access files via symlinks

### Notify maintainers

@aneeshusa @amarshall @adamcstephens

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281481
