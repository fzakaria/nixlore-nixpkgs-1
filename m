From: "kpanuragh" <kpanuragh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] sublist3r: init at 1.1
Date: Mon, 18 Nov 2024 17:48:32 +0000
Message-ID: <357035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357035
X-GitHub-Login: kpanuragh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### **Summary**
This PR adds a new package: **Sublist3r**, a fast subdomain enumeration tool for penetration testers. Sublist3r supports popular search engines such as Google, Yahoo, Bing, Baidu, and Ask to discover subdomains for a given domain name.

Sublist3r's GitHub repository: [Sublist3r](https://github.com/aboul3la/Sublist3r).

Adding this package to Nixpkgs provides users with a convenient way to install and use this tool for security-related tasks.

---

### **Things Done**

#### **Built on platform(s):**
- [x] x86_64-linux
- [ ] aarch64-linux
- [ ] x86_64-darwin
- [ ] aarch64-darwin

#### **Sandboxing:**
- [ ] `sandbox = relaxed`
- [ ] `sandbox = true`

#### **Tests:**
- [x] Basic functionality of all binary files (e.g., `./result/bin/sublist3r --help`) tested.
- [ ] NixOS test(s).
- [ ] Package tests.
- [ ] Core functionality tests.
- [ ] `nixpkgs-review` tests.

#### **Release Notes:**
- [ ] Added a release notes entry if this change is significant or breaking.

#### **Other Checks:**
- [x] Verified the package fits the [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) guidelines.

---

By adding this package, we enable penetration testers and developers to quickly use Sublist3r in their workflows, leveraging Nix's reproducible environment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/357035
base-commit: 4a2fe438081e653fb0556c8fcc036bc003306413
