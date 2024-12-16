From: "thomasfinstad" <thomasfinstad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_curl_8.11.0_=E2=86=92_8.11.1?=
Date: Mon, 16 Dec 2024 07:21:49 +0000
Message-ID: <365525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365525
X-GitHub-Login: thomasfinstad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Package Information

- Package name: curl
- Latest released version: 8.11.1
- Current version on the unstable channel: 8.11.0
- Current version on the stable/release channel: 8.11.0

## Checklist

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

## Notify maintainers

@lovek323

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---

The current version of curl breaks flatpak remotes that uses gzip, see more info here: https://github.com/curl/curl/issues/15509
```sh
$ flatpak --user remote-add --if-not-exists Slicer https://github.com/RafaelPalomar/org.slicer.Slicer-flatpak-repository/raw/main/slicer.flatpakrepo
error: Can't load uri https://github.com/RafaelPalomar/org.slicer.Slicer-flatpak-repository/raw/main/slicer.flatpakrepo: Key file contains line “�������W˒�<���S�
<�(�����͆�p��n�'2�4��wڌ����.�i~e�R7�o�n~��4>����{�W٘�4����8_����q�����?�\��Ϯ����?����2��˷��o����o��w��?����o���o/��|��}�o}�S���]~                                  t�vFz"j�\���H  ]@���ol�l2
��p                                                                                                                            �G}����6��6j��^�͏���Z�z��Ɵ�v��x|��E�ѱY~�20�2�S�cv�og���B� �̳�� [�ց�?��:%�f��"
   ��7kf<��8��j�J�[=P%e|H�jOA��k�l[��\����e&�&�st��
                                                   �{��O�j#s��5Y�+��U0mIR�ud[�m�{��@߫0���o�U�:��ގ������`n+JA7�����fz���V��T��31�[��X�P��Z�������j�8��y�9�” which is not a key-value pair, group, or comment
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365525
