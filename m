From: "lebensterben" <lebensterben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `cargo-semver-checks`
Date: Fri, 27 Dec 2024 22:15:11 +0000
Message-ID: <368659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368659
X-GitHub-Login: lebensterben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix-build -A cargo-semver-checks`

## Build log

Build Log
```
failures:

---- query::tests::all_queries_are_valid stdout ----
thread 'query::tests::all_queries_are_valid' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- query::tests_lints::constructible_struct_adds_field stdout ----
thread 'query::tests_lints::constructible_struct_adds_field' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::auto_trait_impl_removed stdout ----
thread 'query::tests_lints::auto_trait_impl_removed' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::enum_tuple_variant_field_added stdout ----
thread 'query::tests_lints::enum_tuple_variant_field_added' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::enum_variant_added stdout ----
thread 'query::tests_lints::enum_variant_added' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::enum_repr_int_changed stdout ----
thread 'query::tests_lints::enum_repr_int_changed' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::enum_variant_missing stdout ----
thread 'query::tests_lints::enum_variant_missing' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::constructible_struct_adds_private_field stdout ----
thread 'query::tests_lints::constructible_struct_adds_private_field' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests::pub_use_handling stdout ----
thread 'query::tests::pub_use_handling' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::enum_tuple_variant_field_missing stdout ----
thread 'query::tests_lints::enum_tuple_variant_field_missing' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::exported_function_changed_abi stdout ----
thread 'query::tests_lints::exported_function_changed_abi' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::derive_trait_impl_removed stdout ----
thread 'query::tests_lints::derive_trait_impl_removed' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::function_const_removed stdout ----
thread 'query::tests_lints::function_const_removed' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::enum_missing stdout ----
thread 'query::tests_lints::enum_missing' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::function_changed_abi stdout ----
thread 'query::tests_lints::function_changed_abi' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::function_missing stdout ----
thread 'query::tests_lints::function_missing' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::inherent_associated_const_now_doc_hidden stdout ----
thread 'query::tests_lints::inherent_associated_const_now_doc_hidden' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::function_unsafe_added stdout ----
thread 'query::tests_lints::function_unsafe_added' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::function_abi_no_longer_unwind stdout ----
thread 'query::tests_lints::function_abi_no_longer_unwind' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::enum_struct_variant_field_added stdout ----
thread 'query::tests_lints::enum_struct_variant_field_added' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::inherent_method_missing stdout ----
thread 'query::tests_lints::inherent_method_missing' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::inherent_method_now_doc_hidden stdout ----
thread 'query::tests_lints::inherent_method_now_doc_hidden' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::function_now_doc_hidden stdout ----
thread 'query::tests_lints::function_now_doc_hidden' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::function_export_name_changed stdout ----
thread 'query::tests_lints::function_export_name_changed' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::enum_repr_transparent_removed stdout ----
thread 'query::tests_lints::enum_repr_transparent_removed' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::module_missing stdout ----
thread 'query::tests_lints::module_missing' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::function_parameter_count_changed stdout ----
thread 'query::tests_lints::function_parameter_count_changed' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::pub_module_level_const_now_doc_hidden stdout ----
thread 'query::tests_lints::pub_module_level_const_now_doc_hidden' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::enum_repr_int_removed stdout ----
thread 'query::tests_lints::enum_repr_int_removed' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::inherent_associated_pub_const_missing stdout ----
thread 'query::tests_lints::inherent_associated_pub_const_missing' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::function_must_use_added stdout ----
thread 'query::tests_lints::function_must_use_added' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::inherent_method_unsafe_added stdout ----
thread 'query::tests_lints::inherent_method_unsafe_added' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::inherent_method_must_use_added stdout ----
thread 'query::tests_lints::inherent_method_must_use_added' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::enum_struct_variant_field_missing stdout ----
thread 'query::tests_lints::enum_struct_variant_field_missing' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::pub_static_missing stdout ----
thread 'query::tests_lints::pub_static_missing' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::struct_marked_non_exhaustive stdout ----
thread 'query::tests_lints::struct_marked_non_exhaustive' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::pub_module_level_const_missing stdout ----
thread 'query::tests_lints::pub_module_level_const_missing' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::repr_c_removed stdout ----
thread 'query::tests_lints::repr_c_removed' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::repr_packed_removed stdout ----
thread 'query::tests_lints::repr_packed_removed' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::inherent_method_const_removed stdout ----
thread 'query::tests_lints::inherent_method_const_removed' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::pub_static_now_doc_hidden stdout ----
thread 'query::tests_lints::pub_static_now_doc_hidden' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::struct_now_doc_hidden stdout ----
thread 'query::tests_lints::struct_now_doc_hidden' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::pub_static_mut_now_immutable stdout ----
thread 'query::tests_lints::pub_static_mut_now_immutable' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::struct_pub_field_missing stdout ----
thread 'query::tests_lints::struct_pub_field_missing' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::enum_tuple_variant_field_now_doc_hidden stdout ----
thread 'query::tests_lints::enum_tuple_variant_field_now_doc_hidden' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::struct_missing stdout ----
thread 'query::tests_lints::struct_missing' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::struct_must_use_added stdout ----
thread 'query::tests_lints::struct_must_use_added' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::struct_repr_transparent_removed stdout ----
thread 'query::tests_lints::struct_repr_transparent_removed' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::trait_associated_const_now_doc_hidden stdout ----
thread 'query::tests_lints::trait_associated_const_now_doc_hidden' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::sized_impl_removed stdout ----
thread 'query::tests_lints::sized_impl_removed' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::enum_now_doc_hidden stdout ----
thread 'query::tests_lints::enum_now_doc_hidden' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::trait_must_use_added stdout ----
thread 'query::tests_lints::trait_must_use_added' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::trait_method_unsafe_added stdout ----
thread 'query::tests_lints::trait_method_unsafe_added' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::struct_pub_field_now_doc_hidden stdout ----
thread 'query::tests_lints::struct_pub_field_now_doc_hidden' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::struct_with_pub_fields_changed_type stdout ----
thread 'query::tests_lints::struct_with_pub_fields_changed_type' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::trait_removed_supertrait stdout ----
thread 'query::tests_lints::trait_removed_supertrait' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::trait_removed_associated_constant stdout ----
thread 'query::tests_lints::trait_removed_associated_constant' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::trait_method_now_doc_hidden stdout ----
thread 'query::tests_lints::trait_method_now_doc_hidden' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::trait_missing stdout ----
thread 'query::tests_lints::trait_missing' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::trait_method_unsafe_removed stdout ----
thread 'query::tests_lints::trait_method_unsafe_removed' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::trait_removed_associated_type stdout ----
thread 'query::tests_lints::trait_removed_associated_type' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::trait_unsafe_removed stdout ----
thread 'query::tests_lints::trait_unsafe_removed' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::union_must_use_added stdout ----
thread 'query::tests_lints::union_must_use_added' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::union_field_missing stdout ----
thread 'query::tests_lints::union_field_missing' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::tuple_struct_to_plain_struct stdout ----
thread 'query::tests_lints::tuple_struct_to_plain_struct' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::trait_now_doc_hidden stdout ----
thread 'query::tests_lints::trait_now_doc_hidden' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::type_marked_deprecated stdout ----
thread 'query::tests_lints::type_marked_deprecated' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::trait_unsafe_added stdout ----
thread 'query::tests_lints::trait_unsafe_added' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::enum_marked_non_exhaustive stdout ----
thread 'query::tests_lints::enum_marked_non_exhaustive' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::unit_struct_changed_kind stdout ----
thread 'query::tests_lints::unit_struct_changed_kind' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::union_missing stdout ----
thread 'query::tests_lints::union_missing' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::trait_method_missing stdout ----
thread 'query::tests_lints::trait_method_missing' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::union_pub_field_now_doc_hidden stdout ----
thread 'query::tests_lints::union_pub_field_now_doc_hidden' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::method_parameter_count_changed stdout ----
thread 'query::tests_lints::method_parameter_count_changed' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::enum_must_use_added stdout ----
thread 'query::tests_lints::enum_must_use_added' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::constructible_struct_changed_type stdout ----
thread 'query::tests_lints::constructible_struct_changed_type' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::trait_associated_type_now_doc_hidden stdout ----
thread 'query::tests_lints::trait_associated_type_now_doc_hidden' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::repr_packed_added stdout ----
thread 'query::tests_lints::repr_packed_added' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::variant_marked_non_exhaustive stdout ----
thread 'query::tests_lints::variant_marked_non_exhaustive' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::union_now_doc_hidden stdout ----
thread 'query::tests_lints::union_now_doc_hidden' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported

---- query::tests_lints::enum_struct_variant_field_now_doc_hidden stdout ----
thread 'query::tests_lints::enum_struct_variant_field_now_doc_hidden' panicked at src/query.rs:311:14:
failed to load baseline rustdoc: Could not load ./localdata/test_data/enum_must_use_added/old/rustdoc.json file, did you forget to run ./scripts/regenerate_test_rustdocs.sh ?

Caused by:
    rustdoc format v35 for file ./localdata/test_data/enum_must_use_added/old/rustdoc.json is not supported


failures:
    query::tests::all_queries_are_valid
    query::tests::pub_use_handling
    query::tests_lints::auto_trait_impl_removed
    query::tests_lints::constructible_struct_adds_field
    query::tests_lints::constructible_struct_adds_private_field
    query::tests_lints::constructible_struct_changed_type
    query::tests_lints::derive_trait_impl_removed
    query::tests_lints::enum_marked_non_exhaustive
    query::tests_lints::enum_missing
    query::tests_lints::enum_must_use_added
    query::tests_lints::enum_now_doc_hidden
    query::tests_lints::enum_repr_int_changed
    query::tests_lints::enum_repr_int_removed
    query::tests_lints::enum_repr_transparent_removed
    query::tests_lints::enum_struct_variant_field_added
    query::tests_lints::enum_struct_variant_field_missing
    query::tests_lints::enum_struct_variant_field_now_doc_hidden
    query::tests_lints::enum_tuple_variant_field_added
    query::tests_lints::enum_tuple_variant_field_missing
    query::tests_lints::enum_tuple_variant_field_now_doc_hidden
    query::tests_lints::enum_variant_added
    query::tests_lints::enum_variant_missing
    query::tests_lints::exported_function_changed_abi
    query::tests_lints::function_abi_no_longer_unwind
    query::tests_lints::function_changed_abi
    query::tests_lints::function_const_removed
    query::tests_lints::function_export_name_changed
    query::tests_lints::function_missing
    query::tests_lints::function_must_use_added
    query::tests_lints::function_now_doc_hidden
    query::tests_lints::function_parameter_count_changed
    query::tests_lints::function_unsafe_added
    query::tests_lints::inherent_associated_const_now_doc_hidden
    query::tests_lints::inherent_associated_pub_const_missing
    query::tests_lints::inherent_method_const_removed
    query::tests_lints::inherent_method_missing
    query::tests_lints::inherent_method_must_use_added
    query::tests_lints::inherent_method_now_doc_hidden
    query::tests_lints::inherent_method_unsafe_added
    query::tests_lints::method_parameter_count_changed
    query::tests_lints::module_missing
    query::tests_lints::pub_module_level_const_missing
    query::tests_lints::pub_module_level_const_now_doc_hidden
    query::tests_lints::pub_static_missing
    query::tests_lints::pub_static_mut_now_immutable
    query::tests_lints::pub_static_now_doc_hidden
    query::tests_lints::repr_c_removed
    query::tests_lints::repr_packed_added
    query::tests_lints::repr_packed_removed
    query::tests_lints::sized_impl_removed
    query::tests_lints::struct_marked_non_exhaustive
    query::tests_lints::struct_missing
    query::tests_lints::struct_must_use_added
    query::tests_lints::struct_now_doc_hidden
    query::tests_lints::struct_pub_field_missing
    query::tests_lints::struct_pub_field_now_doc_hidden
    query::tests_lints::struct_repr_transparent_removed
    query::tests_lints::struct_with_pub_fields_changed_type
    query::tests_lints::trait_associated_const_now_doc_hidden
    query::tests_lints::trait_associated_type_now_doc_hidden
    query::tests_lints::trait_method_missing
    query::tests_lints::trait_method_now_doc_hidden
    query::tests_lints::trait_method_unsafe_added
    query::tests_lints::trait_method_unsafe_removed
    query::tests_lints::trait_missing
    query::tests_lints::trait_must_use_added
    query::tests_lints::trait_now_doc_hidden
    query::tests_lints::trait_removed_associated_constant
    query::tests_lints::trait_removed_associated_type
    query::tests_lints::trait_removed_supertrait
    query::tests_lints::trait_unsafe_added
    query::tests_lints::trait_unsafe_removed
    query::tests_lints::tuple_struct_to_plain_struct
    query::tests_lints::type_marked_deprecated
    query::tests_lints::union_field_missing
    query::tests_lints::union_missing
    query::tests_lints::union_must_use_added
    query::tests_lints::union_now_doc_hidden
    query::tests_lints::union_pub_field_now_doc_hidden
    query::tests_lints::unit_struct_changed_kind
    query::tests_lints::variant_marked_non_exhaustive

test result: FAILED. 33 passed; 81 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s

error: test failed, to rerun pass `--lib`
error: builder for '/nix/store/bhchs021m928bfvnk7n058nvl89l8wsd-cargo-semver-checks-0.34.0.drv' failed with exit code 101;
       last 25 log lines:
       >     query::tests_lints::trait_method_missing
       >     query::tests_lints::trait_method_now_doc_hidden
       >     query::tests_lints::trait_method_unsafe_added
       >     query::tests_lints::trait_method_unsafe_removed
       >     query::tests_lints::trait_missing
       >     query::tests_lints::trait_must_use_added
       >     query::tests_lints::trait_now_doc_hidden
       >     query::tests_lints::trait_removed_associated_constant
       >     query::tests_lints::trait_removed_associated_type
       >     query::tests_lints::trait_removed_supertrait
       >     query::tests_lints::trait_unsafe_added
       >     query::tests_lints::trait_unsafe_removed
       >     query::tests_lints::tuple_struct_to_plain_struct
       >     query::tests_lints::type_marked_deprecated
       >     query::tests_lints::union_field_missing
       >     query::tests_lints::union_missing
       >     query::tests_lints::union_must_use_added
       >     query::tests_lints::union_now_doc_hidden
       >     query::tests_lints::union_pub_field_now_doc_hidden
       >     query::tests_lints::unit_struct_changed_kind
       >     query::tests_lints::variant_marked_non_exhaustive
       >
       > test result: FAILED. 33 passed; 81 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s
       >
       > error: test failed, to rerun pass `--lib`
       For full logs, run 'nix log /nix/store/bhchs021m928bfvnk7n058nvl89l8wsd-cargo-semver-checks-0.34.0.drv'.
```
## Metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.12.5, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.24.11`
- nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`

## Notify maintainers

@figsoda @matthiasbeyer

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368659
