From: "robert-elles" <robert-elles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rendering crashing in kdenlive
Date: Mon, 04 Mar 2024 19:52:05 +0000
Message-ID: <293315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293315
X-GitHub-Login: robert-elles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Rendering a project in Kdenlive with default rendering settings leads to the following error:

[libprotobuf ERROR /build/source/src/google/protobuf/descriptor_database.cc:642] File already exists in database: opencv-caffe.proto [libprotobuf FATAL /build/source/src/google/protobuf/descriptor.cc:1986] CHECK failed: GeneratedDatabase()->Add(encoded_file_descriptor, size):
terminate called after throwing an instance of 'google::protobuf::FatalException'
what(): CHECK failed: GeneratedDatabase()->Add(encoded_file_descriptor, size):

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293315
